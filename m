From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.17.3 -> 3.18.0
Date: Sat, 25 Sep 2021 08:51:17 +0000
Message-ID: <138091.c927090303@nixpkgs.nixlore.dev>
In-Reply-To: <138091@nixpkgs.nixlore.dev>
References: <138091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138091#issuecomment-927090303
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another victim is `ddar` (in `master` this time): https://hydra.nixos.org/build/154341974
```
basic
  it_shows_usage_1:                                [FAIL]
     ddar -h
    Traceback (most recent call last):
      File "/nix/store/0rf53s4qk8avc99i77v04iwdg8x5qdyj-ddar-1.0/bin/.ddar-wrapped", line 21, in <module>
        import synctus.ddar_pb2, synctus.dds
      File "/nix/store/0rf53s4qk8avc99i77v04iwdg8x5qdyj-ddar-1.0/lib/python2.7/site-packages/synctus/ddar_pb2.py", line 5, in <module>
        from google.protobuf import descriptor as _descriptor
      File "/nix/store/3cy0bc77n9z0a92arsk1mdjkx9wyarij-python2.7-protobuf-3.18.0/lib/python2.7/site-packages/google/protobuf/descriptor.py", line 113
        class DescriptorBase(metaclass=DescriptorMetaclass):
                                      ^
```
