From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soapui: 5.5.0 -> 5.6.0
Date: Sun, 01 Aug 2021 04:24:01 +0000
Message-ID: <131307.c890447604@nixpkgs.nixlore.dev>
In-Reply-To: <131307@nixpkgs.nixlore.dev>
References: <131307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131307#issuecomment-890447604
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Actually that `Exception` existed already before as the application tries to write a log to a non writable location. Startup takes some time can you double check the app does not start?
