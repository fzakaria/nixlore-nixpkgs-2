From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 11:32:59 +0000
Message-ID: <114090.c784136774@nixpkgs.nixlore.dev>
In-Reply-To: <114090@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#issuecomment-784136774
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of fixing this derivation, some more notes:

The sha is invalid
![image](https://user-images.githubusercontent.com/9866621/108834652-55e55780-75c6-11eb-9a9a-d9424abe7e2f.png)

The actual file `https://www.apache.org/dyn/closer.cgi/trafficserver/trafficserver-9.0.0.tar.bz2` just fetches a webpage

![image](https://user-images.githubusercontent.com/9866621/108837652-76afac00-75ca-11eb-9bf1-7cd6e2c54563.png)

![image](https://user-images.githubusercontent.com/9866621/108837745-9e9f0f80-75ca-11eb-92ff-0007c572e17d.png)

---

Also I don't see any submodules in the repo so no reason not to use fetchurl

![image](https://user-images.githubusercontent.com/9866621/108837796-b080b280-75ca-11eb-97ad-6e63e74a7d29.png)
