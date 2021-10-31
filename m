From: "smasher164" <smasher164@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rakudo >= 2021.07 does not build successfully on Darwin
Date: Sun, 31 Oct 2021 21:58:45 +0000
Message-ID: <143908.c955798642@nixpkgs.nixlore.dev>
In-Reply-To: <143908@nixpkgs.nixlore.dev>
References: <143908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143908#issuecomment-955798642
X-GitHub-Login: smasher164
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `tree` to show the files that a working rakudo contains on darwin

```
$ tree $(nix-store -q $(which raku))
/nix/store/jr8yhmib7j4an8jl4yrhrydqw9wx511z-rakudo-2021.06
├── bin
│   ├── perl6
│   ├── perl6-debug
│   ├── perl6-debug-m
│   ├── perl6-gdb-m
│   ├── perl6-lldb-m
│   ├── perl6-m
│   ├── perl6-valgrind-m
│   ├── raku -> rakudo
│   ├── raku-debug -> rakudo-debug
│   ├── rakudo
│   ├── rakudo-debug
│   ├── rakudo-debug-m
│   ├── rakudo-gdb-m
│   ├── rakudo-lldb-m
│   ├── rakudo-m
│   └── rakudo-valgrind-m
└── share
    └── perl6
        ├── core
        │   ├── bin
        │   ├── dist
        │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   ├── precomp
        │   │   └── 58194073BDA3706242636F913C83F02CF0C4FA59
        │   │       ├── 09
        │   │       │   ├── 09AD0895983003F8BD0D4FB6C3B0212C822A7FE8
        │   │       │   ├── 09AD0895983003F8BD0D4FB6C3B0212C822A7FE8.lock
        │   │       │   └── 09AD0895983003F8BD0D4FB6C3B0212C822A7FE8.repo-id
        │   │       ├── 10
        │   │       │   ├── 10E86A71646D649AE0856ACE1737E1FFACC669D6
        │   │       │   ├── 10E86A71646D649AE0856ACE1737E1FFACC669D6.lock
        │   │       │   └── 10E86A71646D649AE0856ACE1737E1FFACC669D6.repo-id
        │   │       ├── 1C
        │   │       │   ├── 1C08282E0E9C9AD04D60AE924EF6A2DD50636161
        │   │       │   ├── 1C08282E0E9C9AD04D60AE924EF6A2DD50636161.lock
        │   │       │   └── 1C08282E0E9C9AD04D60AE924EF6A2DD50636161.repo-id
        │   │       ├── 2D
        │   │       │   ├── 2D4A7CA10695CD2B374573413D261A660E282E2A
        │   │       │   ├── 2D4A7CA10695CD2B374573413D261A660E282E2A.lock
        │   │       │   └── 2D4A7CA10695CD2B374573413D261A660E282E2A.repo-id
        │   │       ├── 50
        │   │       │   ├── 50080754BA481DEC619CEB2A3439D233AA3FB264
        │   │       │   ├── 50080754BA481DEC619CEB2A3439D233AA3FB264.lock
        │   │       │   └── 50080754BA481DEC619CEB2A3439D233AA3FB264.repo-id
        │   │       ├── 55
        │   │       │   ├── 550F0EFC093D87DB6F2BD9C9B87D45C3FB2006CD
        │   │       │   ├── 550F0EFC093D87DB6F2BD9C9B87D45C3FB2006CD.lock
        │   │       │   └── 550F0EFC093D87DB6F2BD9C9B87D45C3FB2006CD.repo-id
        │   │       ├── 5F
        │   │       │   ├── 5F1375E8111D77554BA3439ADBDA4F196381FF56
        │   │       │   ├── 5F1375E8111D77554BA3439ADBDA4F196381FF56.lock
        │   │       │   └── 5F1375E8111D77554BA3439ADBDA4F196381FF56.repo-id
        │   │       ├── 64
        │   │       │   ├── 640513B7D1E5E2EDE6D794F332FBDA16ED5D608C
        │   │       │   ├── 640513B7D1E5E2EDE6D794F332FBDA16ED5D608C.lock
        │   │       │   └── 640513B7D1E5E2EDE6D794F332FBDA16ED5D608C.repo-id
        │   │       ├── 70
        │   │       │   ├── 70EBDA25F44EBFF8734F739F5779D64914083409
        │   │       │   ├── 70EBDA25F44EBFF8734F739F5779D64914083409.lock
        │   │       │   └── 70EBDA25F44EBFF8734F739F5779D64914083409.repo-id
        │   │       ├── 86
        │   │       │   ├── 8660F65A7B3492675BB3B2058DB30E411A4C4E54
        │   │       │   ├── 8660F65A7B3492675BB3B2058DB30E411A4C4E54.lock
        │   │       │   └── 8660F65A7B3492675BB3B2058DB30E411A4C4E54.repo-id
        │   │       ├── 94
        │   │       │   ├── 947BDAB9F96E0E5FCCB383124F923A6BF6F8D76B
        │   │       │   ├── 947BDAB9F96E0E5FCCB383124F923A6BF6F8D76B.lock
        │   │       │   └── 947BDAB9F96E0E5FCCB383124F923A6BF6F8D76B.repo-id
        │   │       ├── AB
        │   │       │   ├── AB70A432F632D4DAA4F51303C8FD7AC82D52DF3E
        │   │       │   ├── AB70A432F632D4DAA4F51303C8FD7AC82D52DF3E.lock
        │   │       │   └── AB70A432F632D4DAA4F51303C8FD7AC82D52DF3E.repo-id
        │   │       ├── B9
        │   │       │   ├── B907C3D79B0C46CD90969C6854540B32202541FE
        │   │       │   ├── B907C3D79B0C46CD90969C6854540B32202541FE.lock
        │   │       │   └── B907C3D79B0C46CD90969C6854540B32202541FE.repo-id
        │   │       ├── C9
        │   │       │   ├── C9095C413D24603E8FE0C9653B4FDA34D0041762
        │   │       │   ├── C9095C413D24603E8FE0C9653B4FDA34D0041762.lock
        │   │       │   └── C9095C413D24603E8FE0C9653B4FDA34D0041762.repo-id
        │   │       ├── D4
        │   │       │   ├── D47B7F04B51CBB19CDF1E266B32AF87ACAE3A08B
        │   │       │   ├── D47B7F04B51CBB19CDF1E266B32AF87ACAE3A08B.lock
        │   │       │   └── D47B7F04B51CBB19CDF1E266B32AF87ACAE3A08B.repo-id
        │   │       ├── DD
        │   │       │   ├── DD6202A4D369F12EC0DFC94D32293844F97E99E6
        │   │       │   ├── DD6202A4D369F12EC0DFC94D32293844F97E99E6.lock
        │   │       │   └── DD6202A4D369F12EC0DFC94D32293844F97E99E6.repo-id
        │   │       ├── E5
        │   │       │   ├── E564ED492C22010CEF050F4409FDD7853321823B
        │   │       │   ├── E564ED492C22010CEF050F4409FDD7853321823B.lock
        │   │       │   └── E564ED492C22010CEF050F4409FDD7853321823B.repo-id
        │   │       └── F6
        │   │           ├── F6EE0F9B2342FC388640DB6A85475CD084B2A95A
        │   │           ├── F6EE0F9B2342FC388640DB6A85475CD084B2A95A.lock
        │   │           └── F6EE0F9B2342FC388640DB6A85475CD084B2A95A.repo-id
        │   ├── repo.lock
        │   ├── resources
        │   ├── short
        │   │   ├── 0D7FDBBC72083980348BED148BF46BD198D51DE8
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 2216470A6AACB2EDEC4887E9EADEC834847AFC5D
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 2BA1EE66FDCF4E625DB5EF9D6FEE9FDB3625D60A
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 33A52796DB3EBB40BEF94B7696A1B0AB7A29B5C5
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 4572C95D8CF876588C349264F7E943A1F258045B
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 5C64D4D594EFA6C5343DC4B7A7F5FE423DAB3B23
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 640AB2BAE07BEDC4C163F679A746F7AB7FB5D1FA
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 6B7A1AECF02807F30DDAD99C02C34440CA036AF6
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 6D917C2DF32BB3F8FB6B5F8E529BB779C3DCA6F7
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 6DD4FE806EB6AA488B589ABD5DAAA57F324F6077
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 7B0F8CAB4CD25DB9B23C6F385F07D6A8128A124E
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 89677CAD3796FF5930AE8E82C7F21D827A14F9EB
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── 9938EA7FBD24E15BFC1DBC1C0C05E6334D5A27CF
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── A7BEDED1F1E6D7B79807BF5661696F687C21E51F
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── AA6BD3F20D89C0C763C948A41AC54C604C5C9B7A
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── AB1077C0C942BA12C447F03F50C117BA2972199D
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── B1B49A477F5975E36B2CEB81543FA9C3CAB302CA
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   ├── B879776A8AE66092E34488CFD4956F8700BDB9DD
        │   │   │   └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   │   └── F6FD7A4346B3BB0E3124991926D729836808DA54
        │   │       └── E14CAA5C7DE5B1A1BAC1ED1155377A9AF4962C18
        │   ├── sources
        │   │   ├── 09AD0895983003F8BD0D4FB6C3B0212C822A7FE8
        │   │   ├── 10E86A71646D649AE0856ACE1737E1FFACC669D6
        │   │   ├── 1C08282E0E9C9AD04D60AE924EF6A2DD50636161
        │   │   ├── 2D4A7CA10695CD2B374573413D261A660E282E2A
        │   │   ├── 50080754BA481DEC619CEB2A3439D233AA3FB264
        │   │   ├── 550F0EFC093D87DB6F2BD9C9B87D45C3FB2006CD
        │   │   ├── 5F1375E8111D77554BA3439ADBDA4F196381FF56
        │   │   ├── 640513B7D1E5E2EDE6D794F332FBDA16ED5D608C
        │   │   ├── 70EBDA25F44EBFF8734F739F5779D64914083409
        │   │   ├── 8660F65A7B3492675BB3B2058DB30E411A4C4E54
        │   │   ├── 947BDAB9F96E0E5FCCB383124F923A6BF6F8D76B
        │   │   ├── AB70A432F632D4DAA4F51303C8FD7AC82D52DF3E
        │   │   ├── B907C3D79B0C46CD90969C6854540B32202541FE
        │   │   ├── C9095C413D24603E8FE0C9653B4FDA34D0041762
        │   │   ├── D47B7F04B51CBB19CDF1E266B32AF87ACAE3A08B
        │   │   ├── DD6202A4D369F12EC0DFC94D32293844F97E99E6
        │   │   ├── E564ED492C22010CEF050F4409FDD7853321823B
        │   │   └── F6EE0F9B2342FC388640DB6A85475CD084B2A95A
        │   └── version
        ├── lib
        │   └── Perl6
        │       ├── Actions.moarvm
        │       ├── BOOTSTRAP
        │       │   ├── v6c.moarvm
        │       │   ├── v6d.moarvm
        │       │   └── v6e.moarvm
        │       ├── Compiler.moarvm
        │       ├── Grammar.moarvm
        │       ├── Metamodel.moarvm
        │       ├── ModuleLoader.moarvm
        │       ├── Ops.moarvm
        │       ├── Optimizer.moarvm
        │       ├── Pod.moarvm
        │       ├── SysConfig.moarvm
        │       └── World.moarvm
        ├── runtime
        │   ├── CORE.c.setting.moarvm
        │   ├── CORE.d.setting.moarvm
        │   ├── CORE.e.setting.moarvm
        │   ├── RESTRICTED.setting.moarvm
        │   ├── dynext
        │   │   └── libperl6_ops_moar.dylib
        │   ├── perl6-debug.moarvm
        │   ├── perl6.moarvm
        │   ├── rakudo-debug.moarvm
        │   └── rakudo.moarvm
        ├── site
        │   ├── bin
        │   ├── dist
        │   ├── precomp
        │   ├── resources
        │   ├── short
        │   ├── sources
        │   └── version
        └── vendor
            ├── bin
            ├── dist
            ├── precomp
            ├── resources
            ├── short
            ├── sources
            └── version

67 directories, 134 files
```
