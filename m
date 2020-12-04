From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjpeg_turbo fails to build on darwin (blocking staging-next)
Date: Fri, 04 Dec 2020 16:20:34 +0000
Message-ID: <105854.c738874885@nixpkgs.nixlore.dev>
In-Reply-To: <105854@nixpkgs.nixlore.dev>
References: <105854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105854#issuecomment-738874885
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That usually happens when hardcoding `-std=c++11` instead of calling `set(CMAKE_CXX_STANDARD 11)`.
