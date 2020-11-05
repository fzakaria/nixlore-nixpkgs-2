From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-python-libraries: write in commit messages it was generated automatically
Date: Thu, 05 Nov 2020 17:11:00 +0000
Message-ID: <102933.c722512983@nixpkgs.nixlore.dev>
In-Reply-To: <102933@nixpkgs.nixlore.dev>
References: <102933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102933#issuecomment-722512983
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suffix looks good to me and the footer as well. 

I think we could take `sys.argv` and include that in the commit message, e.g.

```
f"This commit was generated using {sys.argv}"
```

The header of the script or the `--help` should then describe how to use it (but that's a separate issue imo).
