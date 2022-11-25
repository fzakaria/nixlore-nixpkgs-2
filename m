From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita crashing with "No GSettings schemas are installed on the system"
Date: Fri, 25 Nov 2022 14:13:35 +0000
Message-ID: <201498.c1327522818@nixpkgs.nixlore.dev>
In-Reply-To: <201498@nixpkgs.nixlore.dev>
References: <201498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201498#issuecomment-1327522818
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usually these issues can be reproduced with `XDG_DATA_DIRS= krita` because there's impurities in the environment

and usually the fix is to wrap with gsettings-desktop-schemas

though i can't reproduce this issue on sway xwayland
