From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Mon, 09 Aug 2021 21:53:04 +0000
Message-ID: <118650.c895575681@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-895575681
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet fixed in 5.22
![image](https://user-images.githubusercontent.com/6931743/128777956-6dd0dc78-5ea3-468c-9b1b-06ec048cf29a.png)
However I have also installed Grid WM and I found that the spectacle window got managed by Grid when on X11 it was not, and the window for unlocking kwallet does not get positioned in the center as it does in X11.

Those put thogether suggest that somehow KWin thinks every window is a normal window.
Also the properties of a notification window on wayland
![image](https://user-images.githubusercontent.com/6931743/128779076-0fbf07be-9307-4460-8f94-2bd42308bd5c.png)
![image](https://user-images.githubusercontent.com/6931743/128779379-3af6f858-30c0-443a-b021-6e5e746466e7.png)
