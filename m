From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Cycles rendering too bright in NixOS 21.05
Date: Mon, 25 Oct 2021 00:15:13 +0000
Message-ID: <142701.c950424843@nixpkgs.nixlore.dev>
In-Reply-To: <142701@nixpkgs.nixlore.dev>
References: <142701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142701#issuecomment-950424843
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Blender 2.93.5, one also has to set **Render Properties -> Color Management -> View Transform** to **Standard** (from **Filmic**) to get proper flat shading, like I am to do in my screenshots.
