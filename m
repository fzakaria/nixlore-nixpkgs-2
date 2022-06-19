From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix arm{,64} compilation
Date: Sun, 19 Jun 2022 20:59:53 +0000
Message-ID: <177902.r1011567105@nixpkgs.nixlore.dev>
In-Reply-To: <177902@nixpkgs.nixlore.dev>
References: <177902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177902#pullrequestreview-1011567105
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM - thank you for fixing.

I don't know if there is a "nicer" way of defining the different platform-specific dependencies. It seems that it [was possible to specify multiple runtimes](https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-restore) in the `dotnet restore` command, but that doesn't seem to work anymore:

![image](https://user-images.githubusercontent.com/327488/174499898-215ff4c6-db83-4bb1-b9b1-148781594b09.png)

![image](https://user-images.githubusercontent.com/327488/174499940-394a2961-8bef-4f3b-8028-c257f067af26.png)

Reviewed-by: jojosch <jojosch@users.noreply.github.com>
