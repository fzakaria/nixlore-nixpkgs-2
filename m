From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Mon, 09 Nov 2020 12:48:31 +0000
Message-ID: <102946.c723991962@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-723991962
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar is that `master`?

I don't know the exact details of the format change, but a certain section of data is missing in the "slim" format. It's supposedly redundant, but some programs clearly still depend on it. The wrong `UTC+00` is probably caused by that missing data?
