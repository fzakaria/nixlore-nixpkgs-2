From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.accuweather: init at 0.0.11
Date: Sat, 03 Oct 2020 12:17:47 +0000
Message-ID: <98644.c703094582@nixpkgs.nixlore.dev>
In-Reply-To: <98644@nixpkgs.nixlore.dev>
References: <98644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98644#issuecomment-703094582
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Still getting familiar with contributing to nixpkgs.

I've made the required changes and set the minimum python version at 3.8. The project doesn't list a specific Python version, only Python 3. However, the tests fail on anything less than Python 3.8, and given the module is only 3 months old, it's not a surprise.
