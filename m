From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemux: init at 2021-04-16
Date: Tue, 20 Apr 2021 18:53:55 +0000
Message-ID: <119964.c823522208@nixpkgs.nixlore.dev>
In-Reply-To: <119964@nixpkgs.nixlore.dev>
References: <119964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119964#issuecomment-823522208
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Apr 20, 2021 at 10:12:40AM -0700, Sandro wrote:
>@SuperSandro2000 commented on this pull request.
>```suggestion
>  version = "unstable-2021-04-16";
>```

done

>```suggestion
>    substituteInPlace wemux \
>      --replace tmux ${tmux}/bin/tmux \
>      --replace "/usr/local/etc" "/etc"
>    substituteInPlace man/wemux.1 --replace "/usr/local/etc" "/etc"
>```

good call. done, thx.
