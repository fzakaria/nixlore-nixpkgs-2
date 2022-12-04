From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Switch default openFirewall to false for NixOS services
Date: Sun, 04 Dec 2022 13:14:51 +0000
Message-ID: <204472.c1336409221@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472#issuecomment-1336409221
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could either list the change in the release notes as a breaking action item for users or don't set a default value which will force users to provide a value.

I see, a first step would be to not define the value so nixpkgs-unstable users will need to explicitly set it to true or false on their config, and after a while we could set it to false?
