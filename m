From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: set build timeout at eight hours
Date: Fri, 30 Oct 2020 07:58:34 +0000
Message-ID: <102138.c719379888@nixpkgs.nixlore.dev>
In-Reply-To: <102138@nixpkgs.nixlore.dev>
References: <102138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102138#issuecomment-719379888
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, I think my change may be wrong, maybe it would make sense to use `requiredSystemFeatures = [ "big-parallel" ];`, I don't know. Maybe I should do that instead?
