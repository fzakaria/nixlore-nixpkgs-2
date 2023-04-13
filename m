From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Thu, 13 Apr 2023 19:39:04 +0000
Message-ID: <219498.c1507515619@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1507515619
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 is there anything missing in this pr
can we merge it if its okay

like i said i think hardcoding gsettings better than wrapping system settings
because kcms are shared libraries and other programs interface with them and because of it it will work only on wrapped enviroments (aka enviroments with gsettings schemas) and by patching to wrapped gsettings it will allways run in required enviroment and work

but if applying patch is problemetic, wrapping system settings should be good enough too. at least most people can open orca settings
if wrapping system settings is better please let me know
