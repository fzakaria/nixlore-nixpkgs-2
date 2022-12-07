From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud makes Steam games crash
Date: Wed, 07 Dec 2022 15:26:21 +0000
Message-ID: <204183.c1341131824@nixpkgs.nixlore.dev>
In-Reply-To: <204183@nixpkgs.nixlore.dev>
References: <204183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204183#issuecomment-1341131824
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out this was an issue on my end. I installed mangohud through home-manager and I forgot to update home-manager channel to 22.11. After running home-manager switch, everything works as expected.
