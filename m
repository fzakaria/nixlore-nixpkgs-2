From: "andre-vspry" <andre-vspry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Mon, 14 Feb 2022 00:37:01 +0000
Message-ID: <150837.c1038498328@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1038498328
X-GitHub-Login: andre-vspry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realise that the google cloud console "Equivalent command line" button omits the `--metadata` switch. This lead to the instance not getting ssh keys from oslogin. Since the console log was all I could see and it showed the fetch ssh keys failing, I assumed this was the issue.

My mistake. I've opened an issue for the misleading service failure. #159921
