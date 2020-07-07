From: "emilysnow2477" <emilysnow2477@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.searx.enable throws a werkzeug.contrib error in unstable
Date: Tue, 07 Jul 2020 22:11:04 +0000
Message-ID: <91739.c655162816@nixpkgs.nixlore.dev>
In-Reply-To: <91739@nixpkgs.nixlore.dev>
References: <91739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91739#issuecomment-655162816
X-GitHub-Login: emilysnow2477
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read more about this. Seems #72345 is the culprit. There also appears to be <a href=https://github.com/pallets/werkzeug/pull/1242#issuecomment-629678431>someone looking into it</a>.

I'm closing this issue as it's not specific to just searx.
