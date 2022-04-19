From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Apr 2022 07:37:54 +0000
Message-ID: <141883.c1102211699@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1102211699
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By further neglecting support for qmake, the final approach is now clean and clear:
https://github.com/NickCao/nixpkgs/commit/f5aa39f7770cefbcdb56d2ae0acea3252147095d
After all cmake is not complaining anything about that.
