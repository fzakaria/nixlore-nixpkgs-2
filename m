From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Wed, 29 Mar 2023 04:29:56 +0000
Message-ID: <219498.c1487929659@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1487929659
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'd need both Orca and gsettings in PATH, which I'm not sure is a good idea for all users...

![Screenshot_20230329_072037](https://user-images.githubusercontent.com/110625473/228426075-53817477-7e44-458a-b57f-0027d23df430.png)
orca not needed, user can install if it is not in the path
but gsettings with correct schemas are neded to open settings when orca installed

gsettings should'nt be a problem to ship with kcm's
