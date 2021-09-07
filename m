From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoapods broken due to wrong platform
Date: Tue, 07 Sep 2021 10:26:18 +0000
Message-ID: <136971.c914186964@nixpkgs.nixlore.dev>
In-Reply-To: <136971@nixpkgs.nixlore.dev>
References: <136971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136971#issuecomment-914186964
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there is a `Gemfile.lock` directly in the repo that specifies this:
https://github.com/NixOS/nixpkgs/blob/23d5823337f4502dfa17e192d8c53a47cabcb6b4/pkgs/development/mobile/cocoapods/Gemfile.lock#L91-L92
And I see there is an update script that updates those:
https://github.com/NixOS/nixpkgs/blob/23d5823337f4502dfa17e192d8c53a47cabcb6b4/pkgs/development/mobile/cocoapods/update#L11
Not sure what's the correct way of dealing with his.
