From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Thu, 11 Mar 2021 23:54:56 +0000
Message-ID: <116005.c797128972@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797128972
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The help text of the executable should not contain `.mat2-wrapped`, but `mat2` as usual. This should be possible by patching the `mat2` main script, and insert `prog="mat2"` into the arguments of `argparse.ArgumentParser`, according to https://github.com/takluyver/pynsist/issues/92
