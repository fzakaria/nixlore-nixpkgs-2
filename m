From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Mon, 01 May 2023 08:01:14 +0000
Message-ID: <228730.c1529458890@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1529458890
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks a lot. So I checked: adwaita icons seems to be 28M, while Inkscape is like 98M… so it is indeed non-negligible, but not crazy either. Another solution is to **add only the few missing icons**.

Also, I investigated, and I understand now a bit better what’s going wrong:
- by default, I selected on the welcome screen a theme that seems to select Adwaita GTK’s theme, with icons from a "multicolor" theme, that does not provide the pan-* icons. But I can manually select the system theme instead (breeze in my case), that **does** provide the missing icons:

![image](https://user-images.githubusercontent.com/2164118/235426344-d08864f0-676a-4750-835a-4667c60b14cf.png)


This way I don’t need to install adwaita to get the missing icons. Now, if I install adwaita, it seems like all theme now get the missing icons… that I still can’t explain…
