From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 25 Sep 2023 20:32:57 +0000
Message-ID: <255998.c1734422580@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1734422580
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I had to touch the `protobuf` package you maintain since it didn't export the Python API (especially `python/google/protobuf/proto_api.h`) required by `pybind11_protobuf` (https://github.com/pybind/pybind11_protobuf/blob/main/pybind11_protobuf/check_unknown_fields.h#L7). You might want to check whether you agree.
