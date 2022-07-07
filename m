From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: add kde platform theme
Date: Thu, 07 Jul 2022 21:26:05 +0000
Message-ID: <180570.c1178247840@nixpkgs.nixlore.dev>
In-Reply-To: <180570@nixpkgs.nixlore.dev>
References: <180570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180570#issuecomment-1178247840
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I totally want to test this as last time I tried (7 months ago) `plasma-integration` wasn't enough, but I see that you also added `systemsettings`.

`plasma-integration` should be enough for the kde platform theme to work.

`systemsettings` is needed only to change Qt configuration without the full Plasma installed. It is not mandatory. It could be omitted if there is no need of a tool to change the settings.

I have tested this on my system, and it worked.
