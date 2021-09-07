From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Tue, 07 Sep 2021 05:48:30 +0000
Message-ID: <136751.c914008370@nixpkgs.nixlore.dev>
In-Reply-To: <136751@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#issuecomment-914008370
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aegyo thanks for the review, it is indeed helpful! :pray: 

Thanks for pointing out the `--help` output - sounds like we can patch it to not use `$0` in https://github.com/globalcitizen/taoup/blob/83d355ddac16f43ce075a34933f3a76ce027011b/taoup#L10-L15 and just use `${pname}`.
