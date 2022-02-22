From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 22 Feb 2022 11:16:25 +0000
Message-ID: <135607.c1047690330@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-1047690330
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh indeed, kicad's python terminal (in the PCB editor) fails to open due to something related to wxpython 4.1.1
![image](https://user-images.githubusercontent.com/30512529/155119889-e2e03d3f-5540-4b88-88aa-487c0a743370.png)


i think the only right solution is for wxpython phoenix to switch to using upstream releases of wxwidgets
and they seem quite reluctant to do so (for understandable reasons...)
