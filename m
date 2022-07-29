From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Fri, 29 Jul 2022 23:43:01 +0000
Message-ID: <181605.c1200035921@nixpkgs.nixlore.dev>
In-Reply-To: <181605@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#issuecomment-1200035921
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great. I was looking for this as a GUI disk benchmark for Linux.
> 
> When starting the benchmark with "Flush Pagecache" enabled, i get an error:
> 
> ![Screenshot from 2022-07-30 01-03-39](https://user-images.githubusercontent.com/91113/181858208-02891492-bbbc-450f-963d-ee901814da40.png)
> 
> `kf.auth: Tried to start an invalid action:  "org.jonmagon.kdiskmark.dropcache"`
> 
> Also, when starting, i get this message in terminal:
> 
> ```
> QApplication: invalid style override 'adwaita' passed, ignoring it.
> 	Available styles: Windows, Fusion
> ```
> 
> Maybe you can add adwaita icons?
> 
> Otherwise it works great. Tested on NixOS stable with Pantheon desktop.
> 
> ![Screenshot from 2022-07-30 01-29-49](https://user-images.githubusercontent.com/91113/181860379-7b104f45-12d5-4e77-8393-b5757e74acb8.png)
> 

That kf.auth error is the same one I was getting.
