From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 14:58:32 +0000
Message-ID: <155851.c1018585686@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018585686
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround for slashy systems is to add them to the `systems` list of the thing that is being depended on. So, `nyxt` depends on `iolib/pathname` then I set `iolib.systems` to ` [ "iolib" "iolib/pathname" ]`
