From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wordpress: 5.6.2 -> 5.6.4
Date: Wed, 26 May 2021 17:58:40 +0000
Message-ID: <124517.c848997533@nixpkgs.nixlore.dev>
In-Reply-To: <124517@nixpkgs.nixlore.dev>
References: <124517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124517#issuecomment-848997533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [   23.834736] wordpress-init-site2.local-start[971]: tr: write error: Broken pipe
machine # [   23.851779] wordpress-init-site2.local-start[971]: tr: write error
machine # [   23.870457] wordpress-init-site1.local-start[968]: tr: write error: Broken pipe
machine # [   23.881543] wordpress-init-site1.local-start[968]: tr: write error
machine # [   23.892646] wordpress-init-site1.local-start[977]: tr: write error: Broken pipe
machine # [   23.902598] wordpress-init-site1.local-start[977]: tr: write error
machine # [   23.926872] wordpress-init-site2.local-start[974]: tr: write error: Broken pipe
machine # [   23.938662] wordpress-init-site2.local-start[974]: tr: write error
machine # [   23.957980] wordpress-init-site1.local-start[984]: tr: write error: Broken pipe
machine # [   23.977808] wordpress-init-site1.local-start[984]: tr: write error
machine # [   23.994667] wordpress-init-site2.local-start[981]: tr: write error: Broken pipe
machine # [   24.010011] wordpress-init-site2.local-start[981]: tr: write error
machine # [   24.035973] wordpress-init-site1.local-start[988]: tr: write error: Broken pipe
machine # [   24.049702] wordpress-init-site1.local-start[988]: tr: write error
machine # [   24.078833] wordpress-init-site2.local-start[991]: tr: write error: Broken pipe
machine # [   24.097660] wordpress-init-site2.local-start[991]: tr: write error
machine # [   24.110541] wordpress-init-site1.local-start[997]: tr: write error: Broken pipe
machine # [   24.120625] wordpress-init-site1.local-start[997]: tr: write error
machine # [   24.140334] wordpress-init-site2.local-start[994]: tr: write error: Broken pipe
machine # [   24.158962] wordpress-init-site2.local-start[994]: tr: write error
machine # [   24.164883] systemd[1]: wordpress-init-site2.local.service: Succeeded.
machine # [   24.170768] wordpress-init-site1.local-start[1002]: tr: write error: Broken pipe
machine # [   24.175496] wordpress-init-site1.local-start[1002]: tr: write error
machine # [   24.180412] wordpress-init-site2.local-start[1001]: tr: write error: Broken pipe
machine # [   24.193657] wordpress-init-site2.local-start[1001]: tr: write error
machine # [   24.202372] systemd[1]: Finished wordpress-init-site2.local.service.
machine # [   24.209837] wordpress-init-site1.local-start[1008]: tr: write error: Broken pipe
machine # [   24.219752] wordpress-init-site1.local-start[1008]: tr: write error
machine # [   24.239557] wordpress-init-site2.local-start[1006]: tr: write error: Broken pipe
machine # [   24.243518] wordpress-init-site2.local-start[1006]: tr: write error
machine # [   24.248011] systemd[1]: Starting PHP FastCGI Process Manager service for pool wordpress-site2.local...
machine # [   24.253825] wordpress-init-site1.local-start[1015]: tr: write error: Broken pipe
machine # [   24.257547] wordpress-init-site1.local-start[1015]: tr: write error
machine # [   24.265385] wordpress-init-site2.local-start[1012]: tr: write error: Broken pipe
machine # [   24.269808] wordpress-init-site2.local-start[1012]: tr: write error
machine # [   24.274721] systemd[1]: wordpress-init-site1.local.service: Succeeded.
```

That doesn't look too healthy. o_O
