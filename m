From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:32:48 +0000
Message-ID: <162460.c1056461265@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056461265
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you're going to want to change it to `terminal = false` (literal `false`, not the string `"false"`), and `categories = ["Chat"]` (a list instead of one string. Also, you can drop `type = "Application"` as that's the default anyway.

Edit: actually, you can remove `terminal` entirely, as `false` is also the default.
