From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxu11x0: 1.4 -> 4.1
Date: Fri, 03 Dec 2021 06:03:14 +0000
Message-ID: <148045.r822281322@nixpkgs.nixlore.dev>
In-Reply-To: <148045@nixpkgs.nixlore.dev>
References: <148045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148045#pullrequestreview-822281322
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked MOXA UPort 1130 equipment in mode RS-485 on NixOS 21.11 with 5.10.81 Linux Kernel. The essence of the experiment to transfer data through RS-485 line.  Technique was to connect two converters (UPort 1130) among themselves and get the echo signal.
```
PC (NixOS) - USB0 <-----UPort1130 
          |               |A   | B
          |               |    |
          |               |A   | B
           \ - USB1 <------UPort1130 
```
![image](https://user-images.githubusercontent.com/619015/144553471-6b379d34-a249-4e60-87a6-e1f49242c2bb.png)
I can confirm that it works on real equipment

Reviewed-by: uralbash <uralbash@users.noreply.github.com>
