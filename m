From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Sun, 12 Feb 2023 12:45:20 +0000
Message-ID: <210018.c1427024095@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1427024095
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romatthe, as mentioned previously, you need to symlink the *wrapper* (not the -wrapped script) because it provides all the dependencies required by stl.

I don't think it's an fhsenv issue. The gamescope issue is something else entirely.

Logs are also in `/dev/shm/steamtinkerlaunch`.

@jakehamilton I was not able to get any window to show up whatsoever. How did you configure the game and stl? Is it a native or Proton game? I'm trying to run Proton games by setting stl as the compat tool. No configuration done; everything default.
