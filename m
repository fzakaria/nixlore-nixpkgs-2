From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: 0.3.6 -> 0.4.1
Date: Fri, 29 Oct 2021 10:45:38 +0000
Message-ID: <143163.c954642866@nixpkgs.nixlore.dev>
In-Reply-To: <143163@nixpkgs.nixlore.dev>
References: <143163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143163#issuecomment-954642866
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I can see that it doesn't build on aarch64. It's because SBCL must be built with `linkable-runtime` feature which is said to be only supported by linux i686 and x86_64. 

Should I set `platforms = [ "i686-linux" "x86_64-linux" ];` to only build on those platforms?
