From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: CoBang
Date: Wed, 08 Dec 2021 01:00:27 +0000
Message-ID: <149074.c988394333@nixpkgs.nixlore.dev>
In-Reply-To: <149074@nixpkgs.nixlore.dev>
References: <149074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149074#issuecomment-988394333
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I got the zbar package working. It is not the one from Sourceforge as it doesn't build with Python 3, but there is a repo on Github with the most updated version.

Now, the problem is that I can't get the application to show the camera, as shown here:
![image](https://user-images.githubusercontent.com/8378365/145129651-1225f2b9-1de9-4732-9929-9706ae8dc6ba.png)

I would think this might be related with the gtksink error, but I have already added gst-plugins-good and bad plus gtk3 and no success.
