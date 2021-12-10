From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 10 Dec 2021 14:25:01 +0000
Message-ID: <124556.c991016168@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-991016168
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding CI, it seems like everything works:
![image](https://user-images.githubusercontent.com/410028/145588708-efaca4d0-cf89-438e-bc83-ab4b80bdca27.png)

But looking more closely at it, it turns out all the tests were skipped:
![image](https://user-images.githubusercontent.com/410028/145588874-50ec633c-242d-4c74-a1fb-0ff6bab13b86.png)

So this also needs to be fixed
