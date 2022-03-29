From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password: init
Date: Tue, 29 Mar 2022 21:15:52 +0000
Message-ID: <165806.c1082381491@nixpkgs.nixlore.dev>
In-Reply-To: <165806@nixpkgs.nixlore.dev>
References: <165806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165806#issuecomment-1082381491
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savannidgerinel, I guess there could me some text in the description for the `package` option saying that version 2.0.0 or greater is required. Or better yet, maybe the module could have a check and `throw` if the version of the `1password-cli` provided to the `package` option was lower than 2.0.0.
