From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Tue, 06 Jun 2023 17:58:52 +0000
Message-ID: <235970.c1579220938@nixpkgs.nixlore.dev>
In-Reply-To: <235970@nixpkgs.nixlore.dev>
References: <235970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235970#issuecomment-1579220938
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm I only really though about chromiumVersionAtLeast as a versionRange with no upper bound that would eventually be converted to a versionRange, in which case we would probably want to keep some indiciation of the lower bound.

But you're right, I'll see if I can improve the warning message and comments and remove the conditionals
