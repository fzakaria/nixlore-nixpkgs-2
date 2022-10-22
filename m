From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Sat, 22 Oct 2022 15:04:09 +0000
Message-ID: <197150.c1287820575@nixpkgs.nixlore.dev>
In-Reply-To: <197150@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#issuecomment-1287820575
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the icons by adding missing `qtsvg` dep:

![image](https://user-images.githubusercontent.com/782440/197346341-f5f827a5-30cf-44a7-9273-1434bfc8d94c.png)

So, should I swap them so `prismlauncher` is qt6 and have `prismlauncher-qt5` for qt5?
