From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Tue, 20 Sep 2022 01:39:54 +0000
Message-ID: <162137.c1251736661@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1251736661
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Here goes:
```json
{"app_name":"rustc","timestamp":"2022-09-19 18:16:14.00 +0200","app_version":"","slice_uuid":"00000000-0000-0000-0000-000000000000","build_version":"","platform":1,"share_with_app_devs":0,"is_first_party":1,"bug_type":"309","os_version":"macOS 12.5.1 (21G83)","incident_id":"2C15E1DB-C8B2-4113-B99E-760C76304156","name":"rustc"}
{
  "uptime" : 450000,
  "procLaunch" : "2022-09-19 18:16:05.2987 +0200",
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 301,
  "deployVersion" : 210,
  "modelCode" : "MacBookPro18,4",
  "procStartAbsTime" : 10886722102564,
  "coalitionID" : 61185,
  "osVersion" : {
    "train" : "macOS 12.5.1",
    "build" : "21G83",
    "releaseType" : "User"
  },
  "captureTime" : "2022-09-19 18:16:13.4888 +0200",
  "incident" : "2C15E1DB-C8B2-4113-B99E-760C76304156",
  "bug_type" : "309",
  "pid" : 4531,
  "procExitAbsTime" : 10886918645659,
  "translated" : true,
  "cpuType" : "X86-64",
  "procName" : "rustc",
  "procPath" : "\/private\/tmp\/*\/rustc",
  "parentProc" : "rustc",
  "parentPid" : 4529,
  "coalitionName" : "org.nixos.nix-daemon",
  "crashReporterKey" : "EFC0D1C7-EC2A-3CC9-63CF-2AC12A27D6D2",
  "responsiblePid" : 10076,
  "responsibleProc" : "nix",
  "wakeTime" : 2628,
  "sleepWakeUUID" : "99F48FF6-43C4-4909-8D8F-7ADEF39FCFED",
  "sip" : "enabled",
  "isCorpse" : 1,
  "exception" : {"codes":"0x0000000000000001, 0x0000000000000000","rawCodes":[1,0],"type":"EXC_BAD_INSTRUCTION","signal":"SIGILL"},
  "termination" : {"flags":0,"code":4,"namespace":"SIGNAL","indicator":"Illegal instruction: 4","byProc":"exc handler","byPid":4531},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":10329109,"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":12974873840},"r12":{"value":12974875376},"rosetta":{"tmp2":{"value":4305698964},"tmp1":{"value":533},"tmp0":{"value":4304896248}},"rbx":{"value":4451627008},"r8":{"value":0},"r15":{"value":4305027256,"symbolLocation":440,"symbol":"_rjem_je_tsd_boot_wrapper"},"r10":{"value":0},"rdx":{"value":4451627008},"rdi":{"value":9},"r9":{"value":39},"r13":{"value":4304618840},"rflags":{"value":578},"rax":{"value":39},"rsp":{"value":12974873424},"r11":{"value":4305027256,"symbolLocation":440,"symbol":"_rjem_je_tsd_boot_wrapper"},"rcx":{"value":16660059617534804048},"r14":{"value":4305026824,"symbolLocation":8,"symbol":"_rjem_je_tsd_boot_wrapper"},"rsi":{"value":3}},"queue":"com.apple.main-thread","frames":[{"imageOffset":4304896248,"symbol":"_rjem_je_tsd_tcache_data_init","symbolLocation":520,"imageIndex":0},{"imageOffset":4304895719,"symbol":"_rjem_je_tsd_tcache_enabled_data_init","symbolLocation":39,"imageIndex":0},{"imageOffset":4304903077,"symbol":"_rjem_je_tsd_fetch_slow","symbolLocation":629,"imageIndex":0},{"imageOffset":4304904509,"symbol":"_rjem_je_malloc_tsd_boot0","symbolLocation":141,"imageIndex":0},{"imageOffset":4304652280,"symbol":"jemalloc_constructor","symbolLocation":248,"imageIndex":0},{"imageOffset":85583,"symbol":"invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const","symbolLocation":182,"imageIndex":1},{"imageOffset":243985,"symbol":"invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const","symbolLocation":129,"imageIndex":1},{"imageOffset":208422,"symbol":"invocation function for block in dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const","symbolLocation":557,"imageIndex":1},{"imageOffset":7603,"symbol":"dyld3::MachOFile::forEachLoadCommand(Diagnostics&, void (load_command const*, bool&) block_pointer) const","symbolLocation":129,"imageIndex":1},{"imageOffset":207799,"symbol":"dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const","symbolLocation":179,"imageIndex":1},{"imageOffset":242498,"symbol":"dyld3::MachOAnalyzer::forEachInitializerPointerSection(Diagnostics&, void (unsigned int, unsigned int, unsigned char const*, bool&) block_pointer) const","symbolLocation":118,"imageIndex":1},{"imageOffset":243124,"symbol":"dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const","symbolLocation":386,"imageIndex":1},{"imageOffset":85378,"symbol":"dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const","symbolLocation":144,"imageIndex":1},{"imageOffset":85774,"symbol":"dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&) const","symbolLocation":178,"imageIndex":1},{"imageOffset":85938,"symbol":"dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const","symbolLocation":108,"imageIndex":1},{"imageOffset":165926,"symbol":"dyld4::APIs::runAllInitializersForMain()","symbolLocation":222,"imageIndex":1},{"imageOffset":25485,"symbol":"dyld4::prepare(dyld4::APIs&, dyld3::MachOAnalyzer const*)","symbolLocation":3443,"imageIndex":1},{"imageOffset":21732,"symbol":"start","symbolLocation":388,"imageIndex":1}]},{"id":10329116,"name":"com.apple.rosetta.exceptionserver","frames":[{"imageOffset":18756,"imageIndex":2},{"imageOffset":74720,"imageIndex":2},{"imageOffset":81496,"imageIndex":2}]}],
  "usedImages" : [
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 8602427392,
    "size" : 442368,
    "uuid" : "f71fb3ca-5fcc-3577-9457-b047888a46d1",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 140703125028864,
    "size" : 196608,
    "uuid" : "ef33add1-6b70-3cc9-8bbc-c8544b609d2b",
    "path" : "\/usr\/libexec\/rosetta\/runtime",
    "name" : "runtime"
  }
],
  "sharedCache" : {
  "base" : 140703501877248,
  "size" : 19331678208,
  "uuid" : "f3387257-f96f-3907-b94c-1d7f0ebef98b"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=364.2M resident=0K(0%) swapped_out_or_unallocated=364.2M(100%)\nWritable regions: Total=816.0M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=816.0M(100%)\n\n                                   VIRTUAL   REGION \nREGION TYPE                           SIZE    COUNT (non-coalesced) \n===========                        =======  ======= \nCoreMedia Capture Data               2048K        1 \nCoreMedia Capture Data (reserved)      32K        1         reserved VM address space (unallocated)\nKernel Alloc Once                       8K        1 \nMALLOC                              154.1M       14 \nMALLOC guard page                      96K        5 \nMALLOC_MEDIUM (reserved)            120.0M        1         reserved VM address space (unallocated)\nMALLOC_NANO (reserved)              384.0M        1         reserved VM address space (unallocated)\nRosetta Arena                        4096K        2 \nRosetta Generic                       692K      170 \nRosetta IndirectBranch                 32K        1 \nRosetta JIT                         128.0M        1 \nRosetta Return Stack                   20K        2 \nRosetta Thread Context                 20K        2 \nStack                                8176K        1 \nStack Guard                          56.0M        1 \nVM_ALLOCATE                          11.7M       10 \nVM_ALLOCATE (reserved)                 72K        9         reserved VM address space (unallocated)\n__DATA                               14.1M       60 \n__DATA_CONST                          288K       33 \n__DATA_DIRTY                           58K       22 \n__LINKEDIT                          231.4M       21 \n__OBJC_RO                            82.8M        1 \n__OBJC_RW                            3200K        2 \n__TEXT                              132.8M       58 \ndyld private memory                  1088K        3 \nmapped file                           6.0G      198 \nshared memory                          16K        1 \nunshared pmap                        1728K        1 \n===========                        =======  ======= \nTOTAL                                 7.3G      623 \nTOTAL, minus reserved VM space        6.8G      623 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
}
}
```
