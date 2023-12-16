From: "Granitosaurus" <Granitosaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Publii: desktop CMS for creating static websites
Date: Sat, 16 Dec 2023 06:30:51 +0000
Message-ID: <193461.c1858738518@nixpkgs.nixlore.dev>
In-Reply-To: <193461@nixpkgs.nixlore.dev>
References: <193461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193461#issuecomment-1858738518
X-GitHub-Login: Granitosaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current package got me pretty far except there seems to be some issues with permissions when it comes to saving changes. It keeps throwing errors like this:
```
Rendering process failed
An error occurred during rendering process:

EACCES: permission denied, open '/home/user/Documents/Publii/sites/test/input/themes/simple/assets/css/style.css'
```
For example when pressing the "Preview your changes" button:

![image](https://github.com/NixOS/nixpkgs/assets/5476164/02765604-3a61-4819-98a4-4b314c10834e)

This seems to be nodejs related though I'm not sure what's exactly wrong here.
