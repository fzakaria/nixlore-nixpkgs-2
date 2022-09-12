From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wrangler2
Date: Mon, 12 Sep 2022 20:58:00 +0000
Message-ID: <176233.c1244461067@nixpkgs.nixlore.dev>
In-Reply-To: <176233@nixpkgs.nixlore.dev>
References: <176233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176233#issuecomment-1244461067
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. I'd expect the latest major version, regardless of which package. Might need to update aws-cli to match though...
-------- Original message --------From: Kenny MacDermid ***@***.***> Date: 9/12/22  11:33 AM  (GMT-05:00) To: NixOS/nixpkgs ***@***.***> Cc: David Houston ***@***.***>, Author ***@***.***> Subject: Re: [NixOS/nixpkgs] Package Request: wrangler2 (Issue #176233) 
I'd suggest the opposite. Cloudflare isn't calling this wrangler2 in documentation, they're calling it wrangler, and saying to install it with npm install -g wrangler. The docs list the 1.x version as Wrangler 1 (legacy).
I'd expect installing wrangler to install the latest  version, maybe with the option to install wrangler_1 if I really needed it. I'd be surprised if I read the cloudflare workers documentation, installed wrangler and it didn't match.

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
