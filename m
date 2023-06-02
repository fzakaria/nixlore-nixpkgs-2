From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 19:21:59 +0000
Message-ID: <234977.c1574208158@nixpkgs.nixlore.dev>
In-Reply-To: <234977@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#issuecomment-1574208158
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it appears to be meant to be an escrpit from the get go
```
defp escript do
    [
      main_module: LivebookCLI,
      app: nil
    ]
  end
```
(I just took that from the livebook mix.exs)
So it makes sense to me.

It's amazing that this is packaged, can't wait to use it!
I'll wait 24 hours in case anyone else wants to comment.
