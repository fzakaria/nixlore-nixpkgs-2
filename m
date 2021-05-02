From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.3
Date: Sun, 02 May 2021 16:50:41 +0000
Message-ID: <120325.c830837851@nixpkgs.nixlore.dev>
In-Reply-To: <120325@nixpkgs.nixlore.dev>
References: <120325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120325#issuecomment-830837851
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the `llvmpipe` driver interestingly seems to be fine (noticed that wile working on a VM test for Sway that should also be useful for testing Mesa):
![image](https://user-images.githubusercontent.com/7537109/116819569-def1af80-ab70-11eb-940a-8fab18084566.png)

I also wondered if it's related to one of those but didn't have time for a closer look so far:
- https://gitlab.freedesktop.org/mesa/mesa/-/commit/9a439ebcac0ec27ee8ed9b90e266ac2df5333918
- https://gitlab.freedesktop.org/mesa/mesa/-/commit/f1ec9335a8b39d4c9437c4f5e134deadad9da563
- https://gitlab.freedesktop.org/mesa/mesa/-/commit/4e4962b4649e09b66b6b7862a5b6bfcb95a26e38
