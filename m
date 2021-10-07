From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help updating bluejeans-gui
Date: Thu, 07 Oct 2021 08:50:07 +0000
Message-ID: <140843.c937586780@nixpkgs.nixlore.dev>
In-Reply-To: <140843@nixpkgs.nixlore.dev>
References: <140843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140843#issuecomment-937586780
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@John-Colvin this is why it fails:
```
ymatsiuk at nixps in ~ ❯ curl -Ls https://www.bluejeans.com/downloads | pup 'a[href$=".rpm"] attr{href}'
https://swdl.bluejeans.com/desktop-app/linux/2.24.0/BlueJeans_2.24.0.89.rpm
https://swdl.bluejeans.com/events/release/beta/downloads/BlueJeans_Events.rpm
```
