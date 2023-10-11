From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: Enable mapserver
Date: Wed, 11 Oct 2023 19:54:57 +0000
Message-ID: <259303.c1758434878@nixpkgs.nixlore.dev>
In-Reply-To: <259303@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303#issuecomment-1758434878
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do really question what problem we are solving by doing so. It seems like we are making maintenance work for ourselves for fairly little tangible benefit.

I think the main reason is to keep QGIS default package size down. I guess that vast majority of QGIS package users are using only desktop interface. Also, I think the list of files belonging to server is not changing very often so the maintenance cost wouldn't be very high.
