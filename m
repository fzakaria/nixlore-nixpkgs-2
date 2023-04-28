From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape missing icons
Date: Fri, 28 Apr 2023 12:43:13 +0000
Message-ID: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some icons are missing in Inkscape. Notably all the arrows: 

![image](https://user-images.githubusercontent.com/2164118/235149474-7ffcd932-7481-4130-b3d7-25295d4ccc9d.png)

the bottom-left part:

![image](https://user-images.githubusercontent.com/2164118/235149587-75ed8df0-1446-4ea2-ac68-ba6bbf564395.png)

and most annoyingly, the text align options (left/right/center/…):

![image](https://user-images.githubusercontent.com/2164118/235149835-1cdee078-aa44-4cbf-96f5-257756c9b5d2.png)



### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and run Inkscape

(tested with KDE plasma, if it matters, with dark breeze:
![image](https://user-images.githubusercontent.com/2164118/235150299-0b689945-1e27-4301-8043-0e077c692173.png))

### Additional context


### Notify maintainers

@jtojnar

### Metadata

Tested originally on 2caf4ef5005ecc68141ecb4aac271079f7371c44 (system using flake), but I just tried with:
```
nix run github:NixOs/nixpkgs#inkscape
```
today, same issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228730
