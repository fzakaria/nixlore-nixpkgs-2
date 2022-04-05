From: "demokritos" <demokritos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager wired connection settings are not applied
Date: Tue, 05 Apr 2022 07:14:28 +0000
Message-ID: <166915.c1088346522@nixpkgs.nixlore.dev>
In-Reply-To: <166915@nixpkgs.nixlore.dev>
References: <166915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166915#issuecomment-1088346522
X-GitHub-Login: demokritos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`networking.interfaces.<name>.useDHCP = null;` fixes this issue.
