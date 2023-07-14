From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Fri, 14 Jul 2023 15:22:24 +0000
Message-ID: <115218.c1636017633@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1636017633
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![Screenshot from 2023-07-14 11-37-09](https://user-images.githubusercontent.com/44228513/253538575-db5cad27-5a94-4901-a315-4bf11d88507f.png)
> 
> Thanks @breakds , ooks like Open3d is currently unavailable from the ml-pkgs. Can you confirm that the current open3d you have works or it still needs some fine tuning? @breakds

Right, sorry that I left it broken. It should be fixed now in the main branch. However, like @rowanG077 has mentioned there are still some dependencies for patchelf not being found. I tested it just by loading a `.pcd` file which works.
