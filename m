From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Tue, 15 Aug 2023 23:15:33 +0000
Message-ID: <169447.c1679747787@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1679747787
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, maybe it is not so hard after all?

> It is now possible to hardcode paths of backend binaries, configuration, and resources at compile time in order to met specific FHS or security requirements - e.g. allowing paths only writeable with admin / root privileges.
Those paths are defined by HBINPATH, HCONFPATH, and HSHAREPATH constants.
>
> --<https://peazip.github.io/peazip-sources.html>
