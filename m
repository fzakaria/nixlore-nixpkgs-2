From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 3.1.2 -> 3.1.3
Date: Mon, 30 Nov 2020 14:34:19 +0000
Message-ID: <105363.c735822433@nixpkgs.nixlore.dev>
In-Reply-To: <105363@nixpkgs.nixlore.dev>
References: <105363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105363#issuecomment-735822433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105363` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python27Packages.yoda

  2 packages failed to build:

- sherpa
- yoda-with-root

  7 packages built:

- fastnlo
- herwig
- python37Packages.rivet
- python37Packages.yoda
- rivet (python38Packages.rivet)
- yoda (python38Packages.yoda)
- thepeg

sherpa
```
  CXX      libToolsOrg_la-Getter_Function.lo                                                                                                                                      [40/45777]  CXX      libToolsOrg_la-My_MPI.lo                                                                                                                                                           CXX      libToolsOrg_la-Exception.lo                                                                                                                                                        CXX      libToolsOrg_la-Exception_Handler.lo                                                                                                                                                CXX      libToolsOrg_la-My_File.lo                                                                                                                                                          CXX      libToolsOrg_la-File_IO_Base.lo                                                                                                                                                     CXX      libToolsOrg_la-Read_Write_Base.lo                                                                                                                                                  CXX      libToolsOrg_la-Run_Parameter.lo                                                                                                                                                  Run_Parameter.C:37:15: error: use of undeclared identifier 'CTL_HW'                                                                                                                           int mib[2]={CTL_HW,HW_PHYSMEM};                                                                                                                                                                         ^                                                                                                                                                                             Run_Parameter.C:37:22: error: use of undeclared identifier 'HW_PHYSMEM'                                                                                                                       int mib[2]={CTL_HW,HW_PHYSMEM};                                                                                                                                                                                ^                                                                                                                                                                      Run_Parameter.C:40:7: error: use of undeclared identifier 'sysctl'                                                                                                                            if (sysctl(mib,miblen,&pmem,&len,NULL,0)!=0) {                                                                                                                                                  ^                                                                                                                                                                                     Run_Parameter.C:56:15: error: use of undeclared identifier 'CTL_HW'                                                                                                                           int mib[2]={CTL_HW,HW_AVAILCPU};                                                                                                                                                                        ^
Run_Parameter.C:56:22: error: use of undeclared identifier 'HW_AVAILCPU'
  int mib[2]={CTL_HW,HW_AVAILCPU};
                     ^
Run_Parameter.C:59:7: error: use of undeclared identifier 'sysctl'
  if (sysctl(mib,miblen,&ncpu,&len,NULL,0)!=0) {
      ^
Run_Parameter.C:60:12: error: use of undeclared identifier 'HW_NCPU'
    mib[1]=HW_NCPU;
           ^
Run_Parameter.C:61:9: error: use of undeclared identifier 'sysctl'
    if (sysctl(mib,miblen,&ncpu,&len,NULL,0)!=0) {
        ^
8 errors generated.
make[4]: *** [Makefile:854: libToolsOrg_la-Run_Parameter.lo] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-sherpa-2.2.10.drv-0/SHERPA-MC-2.2.10/ATOOLS/Org'
make[3]: *** [Makefile:594: all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-sherpa-2.2.10.drv-0/SHERPA-MC-2.2.10/ATOOLS/Org'
make[2]: *** [Makefile:493: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-sherpa-2.2.10.drv-0/SHERPA-MC-2.2.10/ATOOLS'
make[1]: *** [Makefile:572: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-sherpa-2.2.10.drv-0/SHERPA-MC-2.2.10'
make: *** [Makefile:498: all] Error 2
```
