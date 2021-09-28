From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: init at 0.3.0-alpha.37
Date: Tue, 28 Sep 2021 22:36:08 +0000
Message-ID: <139681.c929674333@nixpkgs.nixlore.dev>
In-Reply-To: <139681@nixpkgs.nixlore.dev>
References: <139681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139681#issuecomment-929674333
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for testing. Could you try with the two following variables ?
```
  # needed for internal protobuf c wrapper library
  PROTOC = "${protobuf}/bin/protoc";
  PROTOC_INCLUDE = "${protobuf}/include";
```
(protobuf will need to be added to the arguments).
