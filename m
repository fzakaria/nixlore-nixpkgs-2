From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inlyne: 0.2.1 -> 0.3.1
Date: Tue, 09 May 2023 15:56:49 +0000
Message-ID: <230685.c1540452955@nixpkgs.nixlore.dev>
In-Reply-To: <230685@nixpkgs.nixlore.dev>
References: <230685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230685#issuecomment-1540452955
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into an issue when trying to use the fish completions:
```
complete: too many arguments

result/share/fish/vendor_completions.d/inlyne.fish (line 4): 
complete -c inlyne -s w -l page width -d 'Maximum width of page in pixels' -r
^
from sourcing file result/share/fish/vendor_completions.d/inlyne.fish

(Type 'help complete' for related documentation)
```

https://github.com/trimental/inlyne/pull/98 should be able to fix this
