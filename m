From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Fri, 29 Oct 2021 05:19:19 +0000
Message-ID: <137707.c954438206@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-954438206
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It should be easier to fix beam than to keep another version of arrow-cpp
> > 
> > 
> > I don't think so. arrow is a serialization library/format, so major version changes really can result in breaking things, eg. tensorflow-datasets would not be able to load its serialized datasets.
> 
> I don't understand what you mean. Apache Arrow is not an on-disk format. There can be compatibility issues with reading newer Parquet or Avro files with older reader, so using the latest version should be fine unless there are bugs.

I mean we can't be sure without going through the hassle of testing it all, but I would be shocked if major package versions were interchangeable.
