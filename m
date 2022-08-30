From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 30 Aug 2022 14:44:50 +0000
Message-ID: <108598.c1231769792@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-1231769792
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmarreck without any additional debugging information it's impossible to determine what might be causing your game to not work. please include:
- the output of "Help > System Information" in steam (wait for the full output to populate, it may take up to a minute)
- proton logs. you can get those by setting the game's launch arguments to `PROTON_LOG=1 %command%` in steam and launching the game. this will create a file called `steam-<appid>.log` in your home directory.
- relevant system information including nixpkgs revision
