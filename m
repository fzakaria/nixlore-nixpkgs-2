From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Tue, 04 Apr 2023 18:08:53 +0000
Message-ID: <219498.c1496390942@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1496390942
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay i set xdg data dirs before executing gsettings this seems to fix opening orca settings
but orca does not start with desktop session (starts after opening orca settings) this looks like problem with kaccess program. I didnt looked at it much yet but this shouldn't affect this pr and probaly best to fix it in its own pr

@K900 pr should be ready for review
