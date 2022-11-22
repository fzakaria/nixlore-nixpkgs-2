From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qrenderdoc` in renderdoc package: Segmentation fault
Date: Tue, 22 Nov 2022 04:18:35 +0000
Message-ID: <202291.c1323026733@nixpkgs.nixlore.dev>
In-Reply-To: <202291@nixpkgs.nixlore.dev>
References: <202291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202291#issuecomment-1323026733
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been ages since I touched renderdoc, but since it's specifically the GUI that crashes it's probably worth checking if it is related to the Qt version it is built against.
