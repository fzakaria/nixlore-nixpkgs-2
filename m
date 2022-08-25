From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Thu, 25 Aug 2022 18:51:08 +0000
Message-ID: <186570.c1227640079@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1227640079
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CuraEngine's SIGSEGVing when trying to slice so still needs some work.
```
==875635== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==875635==  Bad permissions for mapped region at address 0x6F6968
==875635==    at 0x6F6968: ??? (in /nix/store/m1x4ayvfjhgmfirgk9rl1g9r92h3qdzl-curaengine-5.1.0/bin/CuraEngine)
==875635==    by 0x48A7047: Arcus::MessageTypeStore::registerMessageType(google::protobuf::Message const*) (in /nix/store/7jhrz64hm5wv3yphcfqxcra8m5gx54hz-python3.10-libarcus-5.0.0/lib/libArcus.so.5.0.0)
==875635==    by 0x425143: cura::ArcusCommunication::connect(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, unsigned short) (in /nix/store/m1x4ayvfjhgmfirgk9rl1g9r92h3qdzl-curaengine-5.1.0/bin/CuraEngine)
```
