From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing service doesn't delete folders when `overrideFolders = true`, and folder IDs contain a `/`.
Date: Mon, 07 Apr 2025 08:00:46 +0000
Message-ID: <259748.c2782366064@nixpkgs.nixlore.dev>
In-Reply-To: <259748@nixpkgs.nixlore.dev>
References: <259748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259748#issuecomment-2782366064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why is it so important for people to use `/` in their folder IDs... And I don't think that supporting this usage is worth the effort of adapting to the manual merging required by using `PUT` and not `POST`.
