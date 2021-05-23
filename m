From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sun, 23 May 2021 13:15:07 +0000
Message-ID: <123426.c846561581@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-846561581
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing @jraygauthier and @mkg20001!

I just noticed that the brscan5 config utility wasn't properly 'identifying' network scanners. Pushed a small change to address that issue, and updated the NixOS test to catch that problem.
